From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNUPG Module should create a .gnupg folder in root.
Date: Fri, 27 Oct 2017 07:23:02 +0000
Message-ID: <30856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30856
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you enable gnupg:

```
programs.gnupg.agent.enable = true;
programs.gnupg.agent.enableSSHSupport = true;
```

Then if you try to switch to root login shell:

```
sudo --login
```

Gnupg complains about: 

```
gpg-connect-agent: failed to create temporary file '/root/.gnupg/.#lk0x00000000019ff5b0.matrix-central.17464': No such file or directory
gpg-connect-agent: can't connect to the agent: No such file or directory
gpg-connect-agent: error sending standard options: No agent running
```

It can be fixed by creating `/root/.gnupg`.

Maybe activating the module should ensure that the directory `/root/.gnupg` exists?

Alternatively this could be sent upstream to create the `.gnupg` directory if it doesn't exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30856
