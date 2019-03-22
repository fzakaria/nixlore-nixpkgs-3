From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [soundkonverter] init at 3.0.1
Date: Fri, 22 Mar 2019 07:25:49 +0000
Message-ID: <57793.c475519399@nixpkgs.nixlore.dev>
In-Reply-To: <57793@nixpkgs.nixlore.dev>
References: <57793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57793#issuecomment-475519399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch I think the problem was that the binary is in `$bin` (which is not the same as `$out/bin`, but a different output of the package itself) while the locales are installed into `$out`. So maybe try to move both into the same output.
