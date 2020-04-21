From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 21 Apr 2020 11:50:28 +0000
Message-ID: <76653.c617131871@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-617131871
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed up all the tests by making sure .agda-lib files don't get put in the store. I'll have a look at the remaining documentation issues in a bit. 

I am thinking it is best for now to not try to add an agda-lib file to agda as suggested in https://github.com/agda/agda/issues/4613 , and allow this to be done by upstream agda. We can either ignore the issue and hope we don't accidently put any agda-lib files in the store again or we can put on `--local-interfaces` everywhere
