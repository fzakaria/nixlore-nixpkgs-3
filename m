From: "tobias-pocket" <tobias-pocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.aio-pika: robust channels fail at runtime with aiormq 9.6.4 (AttributeError: on_consumer_cancel_callbacks)
Date: Mon, 28 Dec 2026 15:40:30 +0000
Message-ID: <608543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608543
X-GitHub-Login: tobias-pocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On nixos-26.11 and master, `python3Packages.aio-pika` (10.2.3) is combined with `python3Packages.aiormq` 9.6.4. Opening a channel on a robust connection (`aio_pika.connect_robust`) fails every time:
```
  File ".../aio_pika/robust_channel.py", line 179, in _on_open
    channel.on_consumer_cancel_callbacks.add(self._on_consumer_cancel)
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'Channel' object has no attribute 'on_consumer_cancel_callbacks'
```
The package builds and `import aio_pika` works, so nothing fails at build time. The failure only appears when a robust channel is opened. Plain `aio_pika.connect()` is not affected.

### Cause

- aiormq 9.6.4 is a mistaken version number. Upstream confirmed it was a typo and yanked it from PyPI (https://github.com/mosquito/aiormq/issues/229). Its code predates the 7.x series and has no `Channel.on_consumer_cancel_callbacks`. It came into nixpkgs with 4cd94659826a ("python3Packages.aiormq: 6.9.2 -> 9.6.4").
- aio-pika 10.2.3 declares `aiormq>=7.2.4,<8`, but `pythonRelaxDeps = [ "aiormq" ]` in the aio-pika package removes that bound, so `pythonRuntimeDepsCheck` doesn't catch the mismatch. The aiormq package similarly relaxes its own `pamqp==3.3.0` requirement.

### Steps to reproduce

Offline check, no broker needed:
```console
$ nix shell --impure --expr 'with import <nixpkgs> {}; python3.withPackages (ps: [ ps.aio-pika ])' \
    -c python -c 'import inspect, aiormq; print("on_consumer_cancel_callbacks" in inspect.getsource(aiormq.Channel.__init__))'
False
```
With any local RabbitMQ:
```python
import asyncio
import aio_pika

async def main():
    connection = await aio_pika.connect_robust("amqp://guest:guest@127.0.0.1:5672/")
    async with connection:
        channel = await connection.channel()  # raises the AttributeError above
        print("channel opened:", channel)

asyncio.run(main())
```
### Expected behaviour

The channel opens. With aiormq 7.2.8 (requires `pamqp>=6,<7`) and the same aio-pika 10.2.3 and pamqp 6.0.0, the script above prints `channel opened: 1`.

### Suggested fix

1. `python3Packages.aiormq`: 9.6.4 -> 7.2.8. That is the current upstream release, and the existing pamqp 6.0.0 satisfies its `pamqp>=6,<7`, so the pamqp relax can go too.
2. `python3Packages.aio-pika`: drop `pythonRelaxDeps = [ "aiormq" ]`, so the runtime deps check catches a mismatch like this at build time.
3. Backport to release-26.11.

#557968 identified the 9.6.4 typo earlier, but targets aiormq 7.0.0 / aio-pika 10.0.0, which no longer match master (aio-pika 10.2.3 needs aiormq >= 7.2.4).

### Metadata

- Affected: release-26.11 (6aa7b2cef3e5) and master (b808f0d70a92), x86_64-linux
- Versions: python 3.14.10, aio-pika 10.2.3, aiormq 9.6.4, pamqp 6.0.0
- Not affected: release-25.11 (aio-pika 9.5.8, aiormq 6.9.2, pamqp 3.3.0)

### Notify maintainers

@emilytrau

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608543
