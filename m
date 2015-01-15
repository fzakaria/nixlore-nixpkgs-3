From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Thu, 15 Jan 2015 23:20:20 +0000
Message-ID: <5542.c70181744@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-70181744
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker I have a problem now. If you're ready with something better I'me fine. Till then I'd like to solve my problem (importing huge databases which is done fastest on tmpfs).

@nbp I dropped the assertion. The case where it fails doesn't happen. I disagree though: I think assertions are just ways to make sure that below a line some properties hold.

@offlinehacker In which way does the interface change for you? If you have a close look at the patch it should preserve the old interface because it takes into account services.mysql as well as services.instances.*. It just happens that services.mysql will get the same name as instances.mysql - thus you can use either old or new - but you'll run into problems using old and instances.mysql - because both will try to create a mysql user.
