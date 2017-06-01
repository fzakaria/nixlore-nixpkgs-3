From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtags: 2.8-p1 -> 2.10
Date: Thu, 01 Jun 2017 23:27:12 +0000
Message-ID: <26280.c305647957@nixpkgs.nixlore.dev>
In-Reply-To: <26280@nixpkgs.nixlore.dev>
References: <26280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26280#issuecomment-305647957
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated a bit earlier today with some suggestions from IRC, and the most suspicious diff I could find between Linux and Darwin is a [file](https://github.com/Andersbakken/rct/blob/master/tests/testfile_%C3%84%C3%9F%C3%A9%D7%9E%D7%A9%E6%9C%80%E7%B5%82.txt) with UTF8 characters in its name and contents. When I dumped file listings to a file on each system and opened in emacs, ediff highlighted that file name as a difference. Possibly a red herring, but it's all I came up with.
