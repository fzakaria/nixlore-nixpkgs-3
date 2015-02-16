From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SecurityTool won't build
Date: Mon, 16 Feb 2015 21:40:52 +0000
Message-ID: <6247.c74576619@nixpkgs.nixlore.dev>
In-Reply-To: <6247@nixpkgs.nixlore.dev>
References: <6247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6247#issuecomment-74576619
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley, I don't know much about that override. @joelteon added that in 2dc70592301cea071a57588eb5f03cde2afab352. My guess is, though, that the Haskell override simply revealed the problem; it doesn't cause it. The real problem is that `security_tool` cannot find required header files like `Security/SecCmsBase.h`.
