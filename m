From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Wed, 01 Feb 2017 00:03:21 +0000
Message-ID: <21875.c276533560@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-276533560
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I understand what's going on better now. After some reading I have the next question about `typeMerge`: if say two types `t1` and `t2` are merged (in unspecified order), which type' `typeMerge` gets called? IIUC the operation must be commutative so if I want to support merge of different types (`coercedTo foo finalType` and `finalType`) I must define `coercedTo` logic in _all_ the other types too. Is this correct?
