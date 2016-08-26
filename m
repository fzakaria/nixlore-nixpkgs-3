From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Fri, 26 Aug 2016 11:29:11 +0000
Message-ID: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `pkexec pwd` gives you:

```
polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
==== AUTHENTICATION FAILED ===
Error executing command as another user: Not authorized

This incident has been reported.
```

I don't have a graphical polkit agent running, so `pkexec` should fallback onto `pkttyagent`. However it doesn't seem to work in this case.

Note that to make it work, I have to run `pkttyagent` in a different terminal binding to the PID of the first terminal that is running `pkexec pwd`, and that terminal will show the same workflow but will have succeeded at authentication. But this shouldn't be necessary as the `pkttyagent` should just work on the original terminal when called by `pkexec`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18012
