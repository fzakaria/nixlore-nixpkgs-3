From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Sun, 11 Aug 2019 20:39:54 +0000
Message-ID: <66338.c520258581@nixpkgs.nixlore.dev>
In-Reply-To: <66338@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#issuecomment-520258581
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I remember that I once added the possibility do do root login into the install media via SSH. If the default user is no longer `root` than this is probably no longer needed.
>
> The SSH install workflow would then just be as follows:
>
>     1. Set a password (or public key) for user `nixos`
>
>     2. Enable SSH daemon
>
>     3. Login via `ssh nixos@<target>`
>
>     4. Run `sudo -i`
>
>
> So only password login for normal users is required.

Guess that means you authored
```
 <para>
    If you would like to continue the installation from a different machine you
    need to activate the SSH daemon via <literal>systemctl start
    sshd</literal>. In order to be able to login you also need to set a
    password for <literal>root</literal> using <literal>passwd</literal>.
   </para>

```
I guess we should document it this way, but I believe we should still permit root login with ssh.
