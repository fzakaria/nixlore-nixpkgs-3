From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass, gpg: decryption failed: No secret key
Date: Thu, 12 Dec 2019 09:36:47 +0000
Message-ID: <75551.c564926645@nixpkgs.nixlore.dev>
In-Reply-To: <75551@nixpkgs.nixlore.dev>
References: <75551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75551#issuecomment-564926645
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a change recently (sorry don't have time to find it right now) that caused this. However, you can easily fix it by adding the following to your ```configuration.nix```:

`programs.gnupg.agent.enable = true;`

Hope it works out for you :)
