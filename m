From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd ssh: cp: cannot stat '/etc/secrets/initrd/ssh_host_ed25519_key': No such file or directory
Date: Sat, 11 Apr 2020 15:07:16 +0000
Message-ID: <84976.c612441832@nixpkgs.nixlore.dev>
In-Reply-To: <84976@nixpkgs.nixlore.dev>
References: <84976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84976#issuecomment-612441832
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were right about the quotes. Using:

```
            hostKeys = [ 
                /etc/secrets/initrd/ssh_host_rsa_key
                /etc/secrets/initrd/ssh_host_ed_25519_key
#                "/root/initrd-openssh-key"
            ];
```

and the above fix:

```
cp -Lr "${source}" "$out/secrets/${dest}"
```

made it build successfully.
