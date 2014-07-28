From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python wrapper generator now fixes the argv[0] for console_scripts.
Date: Mon, 28 Jul 2014 10:40:59 +0000
Message-ID: <3387.c50323619@nixpkgs.nixlore.dev>
In-Reply-To: <3387@nixpkgs.nixlore.dev>
References: <3387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3387#issuecomment-50323619
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LD_PRELOAD with an init that checks argv[0] and changes it to the original name? That's safe, the wrapped argv[0] is longer than the original argv[0] :P Also the lib needs to propagate to forks.
