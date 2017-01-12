From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2nd factor authentication turns off 1st factor authentication
Date: Thu, 12 Jan 2017 15:20:03 +0000
Message-ID: <14997.c272190386@nixpkgs.nixlore.dev>
In-Reply-To: <14997@nixpkgs.nixlore.dev>
References: <14997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14997#issuecomment-272190386
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpierre03 Yes.[*] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam.nix#L271 still has `auth sufficient pam_unix.so` followed by L275 which generates also `auth sufficient pam_oath.so`. Why this is problematic is explained in the initial comment.

My fix hard-codes:
```
# Authentication management.
auth required pam_unix.so  likeauth
auth required ${pkgs.oathToolkit}/lib/security/pam_oath.so window=5 usersfile=/etc/users.oath digits=6
```
 
[*] Not tested, but I see no changes in pam.nix since I filed this that could affect the pam file generation.
