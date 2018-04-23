From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cc-wrapper use xargs
Date: Mon, 23 Apr 2018 02:44:51 +0000
Message-ID: <39353.c383439081@nixpkgs.nixlore.dev>
In-Reply-To: <39353@nixpkgs.nixlore.dev>
References: <39353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39353#issuecomment-383439081
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't going to work unless I'm really missing something. Say, if your call is of the form `clang <flag 1> <flag 2> <filename 1> <filename 2> <flag 3> <flag 4>` it's going to be split up to two commands, say
````
clang <flag 1> <flag 2> <filename 1>
clang <filename 2> <flag 3> <flag 4>
````

which will do something completely different.
