From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow users to specify their own SSH moduli file
Date: Fri, 22 May 2015 10:59:04 +0000
Message-ID: <5870.c104621084@nixpkgs.nixlore.dev>
In-Reply-To: <5870@nixpkgs.nixlore.dev>
References: <5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5870#issuecomment-104621084
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSSH still distributes small moduli. Apparently, these cannot be removed from the file because that would render the server incapable of communicating with clients running on old hardware that cannot deal with large primes. IMHO, this means that we cannot throw out small moduli either, because we certainly don't want our users locked out of their server after running `nixos-update switch`. 

Anyway, the available material on the web (http://security.stackexchange.com/questions/41941/consequences-of-tampered-etc-ssh-moduli and http://security.stackexchange.com/questions/79043/is-it-considered-woth-it-to-replace-opensshs-moduli-file in particular) suggests that it's actually more important to use _different moduli_ on every server rather than using very large ones all the time, because attackers have pre-computed their attack vectors for the `moduli` file from OpenSSH long ago.

A `moduli` file is easy to generate with `ssh-keygen`, but the process requires lots of memory and takes well over on hour (on a fast machine), so we cannot do it as part of the boot process. We cannot do it as part of the build either, obviously. So, I guess the only thing we can do is offer our users an option to configure their own `moduli` file in NixOS.
