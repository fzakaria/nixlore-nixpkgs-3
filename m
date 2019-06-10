From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lutris: init at 0.5.2.1
Date: Mon, 10 Jun 2019 14:52:59 +0000
Message-ID: <61742.c500446288@nixpkgs.nixlore.dev>
In-Reply-To: <61742@nixpkgs.nixlore.dev>
References: <61742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61742#issuecomment-500446288
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the main problem with the whole Lutris package currently -- it's not modular. In the end I think we should ask users to install needed packages separately because `buildFHSUserEnv` propagates user PATH now. So users can install `wine`, `steam` etc by themselves and they will just work. This isn't so simple with libraries of course but still is an improvement.
