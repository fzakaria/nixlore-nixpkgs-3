From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sat, 01 Dec 2018 06:58:03 +0000
Message-ID: <38509.c443405325@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-443405325
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) @arianvp 
> What I'm going to do is now change the NixOS module to limit names to 11 characters

Like @andir, I think this is the right way to go. Upstream appears [unwilling to change anything here](https://github.com/systemd/systemd/issues/10721#issuecomment-437816306), and we can actually prevent the user from even switching to a failing configuration by adding such an assertion, so the drawbacks are minimal.
