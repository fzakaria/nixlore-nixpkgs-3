From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM logs to /var/log rather than journal
Date: Tue, 30 May 2017 14:52:26 +0000
Message-ID: <26172.c304903730@nixpkgs.nixlore.dev>
In-Reply-To: <26172@nixpkgs.nixlore.dev>
References: <26172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26172#issuecomment-304903730
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm coming to a conclusion that capturing the output of the greeter as part of `display-manager` may not be possible. While I managed to get its output captured in the journal the greeter runs in a new user session and is no longer considered to be a part of `display-manager` and I believe there is no way to associate the greeter with it. So it seems that the output of `lightdm` and `X` is best that can be done, unless anyone has any other ideas.
