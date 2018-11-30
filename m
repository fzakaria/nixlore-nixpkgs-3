From: "andyholmes" <andyholmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Fri, 30 Nov 2018 08:06:21 +0000
Message-ID: <47059.c443123782@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-443123782
X-GitHub-Login: andyholmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 

I will be adding support for sftp mounts via Gio sometime soon-ish, but at first this will only be a fallback if `sshfs` is not available. Hopefully I can replace the dependency on `sshfs` if all goes well.

To support private key authentication I'll have to use `ssh-add`, but I'll add a meson option and use the same method as other external programs. Let me know if interacting with `ssh-agent` in this way is a problem and I can leave `sshfs` as a fallback.
