From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 11:59:10 +0000
Message-ID: <71684.rc340032975@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340032975
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,685 @@
> [...]
> +                continue
> +            log.log('killing {} (pid {})'.format(machine.name, machine.pid))
> +            machine.process.kill()
> +
> +    log.close()
> +
> +
> +tic = time.time()

```python
if __name__ == "__main__":
    begin = time.time()
    run_tests()
    end = time.time()
    print('test script finished in {:.2f}s'.format(end - begin))
```
