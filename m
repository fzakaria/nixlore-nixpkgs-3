From: "dsxmachina" <dsxmachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use boost with python 3?
Date: Thu, 08 Oct 2020 10:34:18 +0000
Message-ID: <42791.c705483230@nixpkgs.nixlore.dev>
In-Reply-To: <42791@nixpkgs.nixlore.dev>
References: <42791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42791#issuecomment-705483230
X-GitHub-Login: dsxmachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a specific package, that I am having problems with.
Maybe this should go into another Issue, but idk:
I am trying to use boost::python within my own C++ Project, but CMake is not able to find the python module.

In my CMakeLists.txt I have:
`find_package(Boost Components filesystem python3 numpy3 REQUIRED)`
(tried it with '3', '2' or no number)
And my default.nix:
`buildInputs = [ boost167.out boost167.dev ]`

But building results in the CMake Error 'Could NOT find Boost (missing: python3 numpy3)'
