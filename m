From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Wed, 11 Jan 2017 22:22:55 +0000
Message-ID: <20859.c272014732@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-272014732
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggested rules make every user root on the system:
```bash
$ mkdir ~/bin/
$ cat > ~/bin/gopenvpn <<'EOF'
#!/bin/sh
id
echo "oops!"
EOF
$ chmod +x ~/bin/gopenvpn
```
Note that also non-root-user can write to `/nix/store`.
I would suggest to just create a wrapper in `/var/setuid-wrappers/` instead.
That way it at least only allows user to start the real `gopenvpn`.
By the way does gopenvpn allows to use scripts in openvpn profiles?
