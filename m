From: "ppg" <ppg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose suddenly needs sudo
Date: Fri, 22 Dec 2017 18:54:25 +0000
Message-ID: <26023.c353656084@nixpkgs.nixlore.dev>
In-Reply-To: <26023@nixpkgs.nixlore.dev>
References: <26023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26023#issuecomment-353656084
X-GitHub-Login: ppg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps anyone, I was having this issue and it was caused by having files owned by root in my folder, most likely because I was mapping some folders as volumes, but I'm not 100% sure about that. I essentially ran this and things started being happy again:
```
sudo chown -R $USER:$USER .
```

Is there a way `docker-compose` can give a better error message here? I essentially binary searched my compose file paring it down until i had the most basic thing that worked which was very tedious.
