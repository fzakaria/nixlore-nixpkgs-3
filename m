From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pybind11 not installed correctly
Date: Tue, 29 Jan 2019 14:04:18 +0000
Message-ID: <53497.c458551182@nixpkgs.nixlore.dev>
In-Reply-To: <53497@nixpkgs.nixlore.dev>
References: <53497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53497#issuecomment-458551182
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Not installed correctly" is a bit of an overstatement: Pybind11 is a header only library, so it really only needs to be copied into the right place.

The issue stems from the fact that you can install it as a "regular" package or as a python package, which changes how the headers can be discovered and used.

Therefore I opened a pull request to add pybind11 in form of a python package in #54888.
