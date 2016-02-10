From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: 1.3.16 -> 1.3.17
Date: Wed, 10 Feb 2016 01:35:46 +0000
Message-ID: <12899.c182161756@nixpkgs.nixlore.dev>
In-Reply-To: <12899@nixpkgs.nixlore.dev>
References: <12899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12899#issuecomment-182161756
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigating this a bit more, the reason why this fails is that we _already_ disabled the completion tests in 2acc258dff1a37974edd6475851e218bb09e281a but they were enabled again because beetbox/beets@a07cb837aa3257e1e7b6b0265e468b5fa3587df4 moved the `test_completion.sh` file into another place, so `echo echo completion tests passed > test/test_completion.sh` won't work here.
