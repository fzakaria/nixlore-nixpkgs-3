From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.6.4p1 -> 6.7.0p1
Date: Tue, 09 Jun 2020 16:38:05 +0000
Message-ID: <88640.c641421665@nixpkgs.nixlore.dev>
In-Reply-To: <88640@nixpkgs.nixlore.dev>
References: <88640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88640#issuecomment-641421665
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, sorry for having forgotten to report here. yesterday, I got the answer that the setgid is currently required for offline enqueuing, and unfortunately smtpctl is currently not split from sendmail so there's little running around it.

Meaning that we'll have to add a setgid wrapper for smtpctl, I'll try to get to it when I get some spare time, but if someone beats me to it (and I'd love someone to beat me to it :p), feel free to ping me for review :)
