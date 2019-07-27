From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Sat, 27 Jul 2019 21:22:55 +0000
Message-ID: <60732.c515714484@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-515714484
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Ah yes, very much agreed, `DynamicUser` should always be preferred if possible. Only if `DynamicUser` can't be used for some reason (which I think is often the case when the service has to interact with other services or users), we should let NixOS assign a uid.
