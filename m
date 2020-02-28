From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpaks can't be run/installed without org.freedesktop.Accounts interface
Date: Fri, 28 Feb 2020 11:48:29 +0000
Message-ID: <81284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81284
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This is a followup bug from user reports on discourse https://discourse.nixos.org/t/flatpak-error-the-name-org-freedesktop-accounts-was-not-provided-by-any-service-file/6000.

Essentially, people cannot run/install a flatpak without `services.accounts-daemon.enable = true;`

**To Reproduce**
1. Enable flatpak but not AccountsService
2. Try to run/install a flatpak
3. Watch it fail with:
```
# running example
error: The name org.freedesktop.Accounts was not provided by any .service files

# installing example
Error: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
error: Failed to install org.signal.Signal: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.Accounts was not provided by any .service files
```

**Expected behavior**
You can run/install a flatpak without needing AccountsService.
Looking at my comment here https://discourse.nixos.org/t/flatpak-error-the-name-org-freedesktop-accounts-was-not-provided-by-any-service-file/6000/7?u=worldofpeace, it didn't appear it need AccountsService exclusively.

**Additional context**
There was other issues with flatpak, but those will also be solved with https://github.com/NixOS/nixpkgs/pull/80698, which was backported to `staging-20.03`. (it's not in 20.03 yet).

Another thing that's unrelated to this bug, should plasma5 enable AccountsService?
I do see code that matches on that interface https://github.com/search?q=org%3AKDE+org.freedesktop.Accounts&type=Code.

**Workaround**
It's very easy, just enable
```
services.accounts-daemon.enable = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81284
