From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: upgrade to 20.0.0
Date: Tue, 07 Apr 2020 13:25:38 +0000
Message-ID: <83080.c610385203@nixpkgs.nixlore.dev>
In-Reply-To: <83080@nixpkgs.nixlore.dev>
References: <83080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83080#issuecomment-610385203
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have a look this week and next on graalvm8. But yes I agree, the derivation is a mess of patches. This is a beast. And despite 10MB of logs, we can't see what went wrong because the logs are piped to logfiles from java, and if those logs were shows, the logfile would increase 10x.

The idea of graalvm8 and graalvm11, I think the java11 support was brand new when I made the last update, and it didn't work if I remember correctly, but now a major version later, it could work fine.

I'll try to refactor and comment the derivation, but I'm not sure I can decrease the complexity much.
