From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Wed, 28 Dec 2016 20:42:50 +0000
Message-ID: <21327.c269537887@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-269537887
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue here is that spender doesn't trust the user namespace code enough to grant unprivileged access to it. You might disagree, in which case I'd just turn off the kernel patch rather than try to circumvent it with a setuid wrapper that will basically have the same effect in a more roundabout way.
