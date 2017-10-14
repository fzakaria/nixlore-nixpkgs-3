From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd batch command broken
Date: Sat, 14 Oct 2017 18:22:08 +0000
Message-ID: <12392.c336653926@nixpkgs.nixlore.dev>
In-Reply-To: <12392@nixpkgs.nixlore.dev>
References: <12392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12392#issuecomment-336653926
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, you're right. Removing "exec " fixes it.

Another way to fix it is to tell batch to run /run/wrappers/bin/at if that path exists and is executable, which I tried first. I like the "s/exec //" patch better, if only I could find some documentation explaining the behaviour.
