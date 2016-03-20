From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sun, 20 Mar 2016 11:42:16 +0000
Message-ID: <14053.c198909720@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-198909720
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant by "changing the semantics" is best explained with the following example:

If you have an option definition that can be interpreted with both side of the "either", then you will consider the first operand of either to merge the values.

The problem appears, as soon as you have a second option definition, but which only validates with the second type.  In such case, the first option definition would be interpreted with the second type instead of the first one, as it used to be without the second option definition.

I think it would be wise to ensure that either is exclusive.  I understand the need for having a simple type, as a way to make a simple/refined interface. (even if I would be tempted to have the simple type definition be mapped to one of the submodule options instead of using either)

Still I think the patch which got landed lack the disjoint feature, which I do not want to have to explain nor support in the future.
