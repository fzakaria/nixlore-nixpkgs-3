From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vagrant salt provisioner is broken
Date: Mon, 16 Feb 2015 21:36:17 +0000
Message-ID: <6374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6374
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vagrant's salt provisioner is broken in 14.12. This file:

```
/nix/store/hash-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/vagrant-1.6.5/plugins/provisioners/salt/bootstrap-salt.sh
```

Is executed on guest machine, but it has changed path to shell:

```
#!/nix/store/hash-bash-4.3-p30/bin/sh - 
```

So it fails with error:

```
bash: /tmp/bootstrap_salt.sh: /nix/store/hash-bash-4.3-p30/bin/sh: bad interpreter: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6374
