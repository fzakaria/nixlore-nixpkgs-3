From: "MichaelBergquistSuarez" <MichaelBergquistSuarez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshguard: service won't start
Date: Sun, 17 Dec 2017 18:24:15 +0000
Message-ID: <30701.c352275018@nixpkgs.nixlore.dev>
In-Reply-To: <30701@nixpkgs.nixlore.dev>
References: <30701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30701#issuecomment-352275018
X-GitHub-Login: MichaelBergquistSuarez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still learning nix so I'm not even sure how to test this. It's a long shot. But `mkdir -p /var/lib/sshguard ` is currently defined in `postStart`. Shouldn't it be defined in `preStart`? 

**Edit:**
Nah, I think I managed to test it. That only moved the problem to `preStart`
