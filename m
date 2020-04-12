From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A declarative secure-by-default headless weechat
Date: Sun, 12 Apr 2020 14:16:42 +0000
Message-ID: <85080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85080
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_tl;dr `services.weechat` isn't declarative and is hard-to-make secure. I'm working on it. This bug is how I'm tracking it._

`services.weechat` has a few problems:
* the config in `/var/lib/weechat/` is mutated by weechat and the user (who issues commands such as `set foo bar`, and is thus impure.
* the only (?) supported way to [configure weechat in NixOS is via `--run-command`](https://github.com/NixOS/nixpkgs/blob/aad81ec8cd158a9e11f4d35fc6022d1300fcb4c6/doc/builders/packages/weechat.xml#L43-L47), which executes on startup, after the mutable config is read from disk, and thus a robust config has to undo any potential unwanted config that has been written to disk
* logs are written to `/var/lib/weechat` rather than stdout and `/var/log/weechat`
* it's difficult to securely enable the relay
    * Weechat enables plugins that perform exec by default, such as `exec`, `ruby`, `python`, `guile`, etc.
    * the relay happily relays exec commands
    * Thus, the relay will perform remote code execution protected by the relay's authentication. I have no evidence this is exploitable, but it doesn't have as many eyes as typical authentication implementations (OpenSSH, OpenSSL), and doesn't exhibit defense-in-depth.
    * The risk can be mitigated with a plugin allow list (`weechat.plugin.autoload`) and a relay command allow list (`relay.weechat.commands`), but even if you have suitable values for these, the aforementioned impure config makes it difficult to have confidence this config remains working.
* it's difficult to sandbox, since a typical weechat installation as a mutable-anything-goes box.

I propose `services.weechat-headless`:
* declarative Weechat config in NixOS: we'll generate the config files (`irc.conf`, `relay.conf`, etc.)
* immutable config (Weechat will be prohibited from writing over it)
* secure-by-default
    * only core plugins enabled by default
    * a documented way to enable the relay, and the relay command allow list.
    * a `DynamicUser=` sandbox, and more hardening.
    * no local access via `screen`

I have a working prototype of this, and came across a few issues:
* Weechat documentation advises users to use `/set` rather than write config files by hand.
* Weechat's config parser is sensitive (e.g. `foo = "bar"` will parse, `foo="bar"` will not)
* Weechat's config parser will ignore parse errors and fallback to default values.
* Weechat writes its main log (`weechat.log`) to the same directory as its config files. This blocks us being able to make the config read-only, which is how we preserve purity.

Here's the plan:

- [x] Patch Weechat upstream to log to stdout, if running in headless mode. https://github.com/weechat/weechat/issues/1475
- [ ] Write `services.weechat-headless` (is `weechat-relay` a better name? It's more descriptive of its intended usecase.)
- [ ] Document how to enable the relay on `services.weechat-headless`.
- [ ] Optional: Patch Weechat upstream to treat config parse errors as failures, if running in headless mode.
- [ ] Optional: Write a function to convert a Nix attrset into the ini-_like_ format that Weechat expects. This will make the module easier to use, and mean users are less likely to have invalid config.
- [x] Optional: Patch Weechat upstream to reload config files (i.e. `/reload`) on SIGHUP, so when a user changes their Weechat config in NixOS, their `weechat-headless.service` can be reloaded rather than restarted. https://github.com/weechat/weechat/issues/1476
- [ ] Optional: Figure out how to handle buffer unread state tracking, which is typically stored in config files. When those config files are read-only, unread state will not persist across restarts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85080
