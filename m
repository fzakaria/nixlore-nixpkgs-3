From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Thu, 12 Mar 2015 06:19:30 +0000
Message-ID: <5409.c78429610@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-78429610
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like cups-browsed.service depends on cups.service

That’s clearly a typo. Either it should be fixed here or the service should be renamed. #6767.

> cups-browsed[2759]: Remote support for DNSSD not supported

Funny. `cups-browsed` was built without Avahi. I’ll fix it soon (there are some unexpected issues with it right now which I’m looking into…)

> ```
> $ avahi-browse _ipp._tcp -r
> ```

Your printer looks fine, cups should see it once you get the fixed cups-browsed with Avahi support.
