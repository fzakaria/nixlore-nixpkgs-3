From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate service: allow customisation
Date: Tue, 17 Jun 2014 19:03:39 +0000
Message-ID: <2963.c46350758@nixpkgs.nixlore.dev>
In-Reply-To: <2963@nixpkgs.nixlore.dev>
References: <2963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2963#issuecomment-46350758
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Going for full documentation of every configuration option (I'm thinking env vars, command line switches, every config file option) is a huge task. But it can also bring really awesome features…

It pretty much boils down to the burden on whoever up and writes and then maintains the modules. If someone else prefers `extraFlags` approach in the modules they write, they can still do it.

Something I haven't considered it is to allow both, specific options and `extraFlags` and if extraFlags is set then that's used, otherwise specific options are used. I'm afraid of confusion to the user though, even if documented carefully.
