From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Fri, 03 Jan 2020 11:10:41 +0000
Message-ID: <76861.c570543465@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-570543465
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we solve the problem by flipping the `either` arguments where necessary?
In the long run parameters like this add up to a significant overhead for users and maintainers, in particular
 - documentation becomes harder to use
 - complexity of the module system logic
 - code breaking when eventually switching from `submodule` to `submoduleWith`

We should lean towards simplification and document any required changes to user modules in the release notes.
