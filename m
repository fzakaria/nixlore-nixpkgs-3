From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: restrict network access to Gotenberg & Tika
Date: Mon, 21 Dec 2026 08:51:25 +0000
Message-ID: <605296.c7906746798@nixpkgs.nixlore.dev>
In-Reply-To: <605296@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296#issuecomment-7906746798
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221085125.oh17y5cYVOOvhYl-z4a706FQav_Hji8iRX2Kn6hlFKc@z>

Thx for the quick review, I will apply most of your suggestions quickly

> I found out that we are on a super old version from 2025 with CVEs, so updating that is much more important.

obviously that is indeed more important :sweat_smile: good that you catched that


> It also has many other options to restrict how it uses internet, so this is more like a bit of feature creep that duplicates already existing upstream options. 

I get the feature creep, but saying to Gotenberg to not connect to the internet & making systemd enforce that are IMO 2 different "features". The first gets you some security & sane error messages. The second gives security even when a vulnerability in Gotenberg is exploited to make Gotenberg ignore its setting. If Gotenberg has a global setting for the former which we could also inject on `.restrictNetwork = true`, then I would also do that, primarily to get the sane error messages. People who then want to have such a feature will most probably encounter `.restrictNetwork` and its full consequences.


> So I think the best way forward here would probably be an extended configureTika description which mentions the code you can set to further restrict networking or we write it in the manual.

I see what you mean, I added a short description to `services.paperless.configureTika` as well, linking to the other two options.

Through I would assume 2 things:
- as upstream configured the same in https://github.com/paperless-ngx/paperless-ngx/commit/6e7154ef648359bc8d042dc5d2f4be31654f2b90, those settings should not conflict with the intended usage in Paperless
- having `services.paperless.configureTika = true;` implies IMO "I do not care about Gotenberg&Tika, as long as my Paperless works fine", so users which are then also using either Gotenberg/Tika not as Paperless intended are to expect breaking changes

Thats also why I would backport them. IMO if a user does not want breaking changes to its custom Tika use case, then they should have `.configureTika = false;` and configure it manually.


> I really want to avoid more custom code for the paperless and related modules as it is already challenging to support in its current form with eg the exporter which has been broken already for months before someone noticed. 😅

I kinda get that, as adding that felt duplicated to what upstream did. But at least here it is due to the different deployment method in nixpkgs.
