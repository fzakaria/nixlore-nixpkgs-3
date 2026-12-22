From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Oterm: "OperationalError: no such column: thinking"
Date: Tue, 22 Dec 2026 20:23:25 +0000
Message-ID: <606117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606117
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222202325.Wr6KY3Mbgii5wid7RxCdwmaCdQ0veHW4PzY1bwTITb8@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Unable to use oterm with ollama

### Steps to reproduce

1. Declare oterm in your nixos config file
2. Have ollama and models running (also in your config file)
3. Run oterm

### Minimal reproducer
```nix

```
### Expected behaviour

Oterm will not run; met with an error.

But running ollama (in CLI) works fine.

### Screenshots

_No response_

### Relevant log output
```console
[nprevail@nixos:~]$ oterm
╭─────────────────────────────────────── Traceback (most recent call last) ────────────────────────────────────────╮
│ /nix/store/40ddwyxsd4sbq2935sdlc78s7rnrw8bn-oterm-0.26.1/lib/python3.14/site-packages/oterm/app/oterm.py:237 in  │
│ on_mount                                                                                                         │
│                                                                                                                  │
│   234 │   │   # Tools load first: the store upgrade that qualifies MCP tool names by                             │
│   235 │   │   # server needs the connected servers' tool lists.                                                  │
│   236 │   │   await load_tools()                                                                                 │
│ ❱ 237 │   │   store = await Store.get_store()                                                                    │
│   238 │   │   theme = appConfig.get("theme")                                                                     │
│   239 │   │   if theme:  # pragma: no branch                                                                     │
│   240 │   │   │   if theme == "dark":                                                                            │
│                                                                                                                  │
│ ╭─────────────────────────────────────── locals ────────────────────────────────────────╮                        │
│ │ self = OTerm(title='oterm', classes={'-dark-mode'}, pseudo_classes={'focus', 'dark'}) │                        │
│ ╰───────────────────────────────────────────────────────────────────────────────────────╯                        │
│                                                                                                                  │
│ /nix/store/40ddwyxsd4sbq2935sdlc78s7rnrw8bn-oterm-0.26.1/lib/python3.14/site-packages/oterm/store/store.py:78 in │
│ get_store                                                                                                        │
│                                                                                                                  │
│    75 │   │   │   │   │   db_version                                                                             │
│    76 │   │   │   │   ):                                                                                         │
│    77 │   │   │   │   │   for step in steps:                                                                     │
│ ❱  78 │   │   │   │   │   │   await step(self.db_path)                                                           │
│    79 │   │   │   await self.set_user_version(current_version)                                                   │
│    80 │   │   cls._store = self                                                                                  │
│    81 │   │   return self                                                                                        │
│                                                                                                                  │
│ ╭───────────────────────────────────────── locals ──────────────────────────────────────────╮                    │
│ │ current_version = '0.26.1'                                                                │                    │
│ │       data_path = PosixPath('/home/nprevail/.local/share/oterm')                          │                    │
│ │      db_version = '0.6.1'                                                                 │                    │
│ │            self = <oterm.store.store.Store object at 0x7e31ee47dbe0>                      │                    │
│ │           steps = [                                                                       │                    │
│ │                   │   <function add_provider_remove_format_keep_alive at 0x7e31fdb22fb0>, │                    │
│ │                   │   <function migrate_tools_to_names at 0x7e31fdb23270>,                │                    │
│ │                   │   <function migrate_parameters at 0x7e31fdb23110>                     │                    │
│ │                   ]                                                                       │                    │
│ │         version = '0.15.0'                                                                │                    │
│ ╰───────────────────────────────────────────────────────────────────────────────────────────╯                    │
│                                                                                                                  │
│ /nix/store/40ddwyxsd4sbq2935sdlc78s7rnrw8bn-oterm-0.26.1/lib/python3.14/site-packages/oterm/store/upgrades/v0_15 │
│ _0.py:11 in add_provider_remove_format_keep_alive                                                                │
│                                                                                                                  │
│    8 async def add_provider_remove_format_keep_alive(db_path: Path) -> None:                                     │
│    9 │   """Migrate chat table: add provider column, remove format and keep_alive columns."""                    │
│   10 │   async with aiosqlite.connect(db_path) as connection:                                                    │
│ ❱ 11 │   │   await connection.executescript(                                                                     │
│   12 │   │   │   """                                                                                             │
│   13 │   │   │   BEGIN TRANSACTION;                                                                              │
│   14                                                                                                             │
│                                                                                                                  │
│ ╭─────────────────────────────── locals ───────────────────────────────╮                                         │
│ │ connection = <aiosqlite.core.Connection object at 0x7e31ee5d6490>    │                                         │
│ │    db_path = PosixPath('/home/nprevail/.local/share/oterm/store.db') │                                         │
│ ╰──────────────────────────────────────────────────────────────────────╯                                         │
│                                                                                                                  │
│ /nix/store/i3ykzb563vp4z0inbgsgi2gbs3x1k5cj-python3.14-aiosqlite-0.22.1/lib/python3.14/site-packages/aiosqlite/c │
│ ore.py:255 in executescript                                                                                      │
│                                                                                                                  │
│   252 │   @contextmanager                                                                                        │
│   253 │   async def executescript(self, sql_script: str) -> Cursor:                                              │
│   254 │   │   """Helper to create a cursor and execute a user script."""                                         │
│ ❱ 255 │   │   cursor = await self._execute(self._conn.executescript, sql_script)                                 │
│   256 │   │   return Cursor(self, cursor)                                                                        │
│   257 │                                                                                                          │
│   258 │   async def interrupt(self) -> None:                                                                     │
│                                                                                                                  │
│ ╭──────────────────────────────────────────────── locals ─────────────────────────────────────────────────╮      │
│ │       self = <aiosqlite.core.Connection object at 0x7e31ee5d6490>                                       │      │
│ │ sql_script = '\n            BEGIN TRANSACTION;\n\n            CREATE TABLE chat_new (\n           '+697 │      │
│ ╰─────────────────────────────────────────────────────────────────────────────────────────────────────────╯      │
│                                                                                                                  │
│ /nix/store/i3ykzb563vp4z0inbgsgi2gbs3x1k5cj-python3.14-aiosqlite-0.22.1/lib/python3.14/site-packages/aiosqlite/c │
│ ore.py:160 in _execute                                                                                           │
│                                                                                                                  │
│   157 │   │                                                                                                      │
│   158 │   │   self._tx.put_nowait((future, function))                                                            │
│   159 │   │                                                                                                      │
│ ❱ 160 │   │   return await future                                                                                │
│   161 │                                                                                                          │
│   162 │   async def _connect(self) -> "Connection":                                                              │
│   163 │   │   """Connect to the actual sqlite database."""                                                       │
│                                                                                                                  │
│ ╭─────────────────────────────────────────────────── locals ───────────────────────────────────────────────────╮ │
│ │     args = ('\n            BEGIN TRANSACTION;\n\n            CREATE TABLE chat_new (\n           '+697,)     │ │
│ │       fn = <built-in method executescript of sqlite3.Connection object at 0x7e31ee426b60>                    │ │
│ │ function = functools.partial(<built-in method executescript of sqlite3.Connection object at 0x7e31ee426b60>, │ │
│ │            '\n            BEGIN TRANSACTION;\n\n            CREATE TABLE chat_new (\n                "id"    │ │
│ │            INTEGER,\n                "name"      TEXT,\n                "model"     TEXT NOT NULL,\n         │ │
│ │            "system"    TEXT,\n                "provider"  TEXT DEFAULT "ollama",\n                           │ │
│ │            "parameters" TEXT DEFAULT "{}",\n                "tools"     TEXT DEFAULT "[]",\n                 │ │
│ │            "thinking"  BOOLEAN DEFAULT 0,\n                PRIMARY KEY("id" AUTOINCREMENT)\n                 │ │
│ │            );\n\n            INSERT INTO chat_new(id, name, model, system, provider, parameters, tools,      │ │
│ │            thinking)\n            SELECT id, name, model, system, "ollama", parameters, tools, thinking FROM │ │
│ │            chat;\n\n            DROP TABLE chat;\n\n            ALTER TABLE chat_new RENAME TO chat;\n\n     │ │
│ │            COMMIT;\n            ')                                                                           │ │
│ │   future = <Future finished exception=OperationalError('no such column: thinking')>                          │ │
│ │   kwargs = {}                                                                                                │ │
│ │     self = <aiosqlite.core.Connection object at 0x7e31ee5d6490>                                              │ │
│ ╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────╯ │
│                                                                                                                  │
│ /nix/store/i3ykzb563vp4z0inbgsgi2gbs3x1k5cj-python3.14-aiosqlite-0.22.1/lib/python3.14/site-packages/aiosqlite/c │
│ ore.py:63 in _connection_worker_thread                                                                           │
│                                                                                                                  │
│    60 │   │                                                                                                      │
│    61 │   │   try:                                                                                               │
│    62 │   │   │   LOG.debug("executing %s", function)                                                            │
│ ❱  63 │   │   │   result = function()                                                                            │
│    64 │   │   │                                                                                                  │
│    65 │   │   │   if future:                                                                                     │
│    66 │   │   │   │   future.get_loop().call_soon_threadsafe(set_result, future, result)                         │
│                                                                                                                  │
│ ╭───────────────────────────── locals ─────────────────────────────╮                                             │
│ │ future = <Future finished result=<object objec...x7e3201f82d50>> │                                             │
│ │ result = <object object at 0x7e3201f82d50>                       │                                             │
│ │     tx = <_queue.SimpleQueue object at 0x7e31edb5a5c0>           │                                             │
│ ╰──────────────────────────────────────────────────────────────────╯                                             │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
OperationalError: no such column: thinking
```
### Additional context

_No response_

### System metadata

[nprevail@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 26.11 (Zokor), 26.11.2683.1a164748c5d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11, unstable"`
 - nixpkgs: `/nix/store/42hvif7krm4apprlqdjh7zk3yj0i3504-nixos-26.11/nixos`

### Notify maintainers

@gaelj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606117
