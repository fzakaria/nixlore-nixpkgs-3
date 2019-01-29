From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pybind11: init at 2.2.4
Date: Tue, 29 Jan 2019 19:36:35 +0000
Message-ID: <54888.c458677315@nixpkgs.nixlore.dev>
In-Reply-To: <54888@nixpkgs.nixlore.dev>
References: <54888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54888#issuecomment-458677315
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To quote @yuriaisaka in https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-366212544:

> pybind11 can be used in two ways: as a tool to embed python runtime to C++, and as a tool to write python modules using C++. The easiest way to achieve the latter is to use the CMake function pybind11_add_module() provided by pybind11, [...]

That is why there is a CMake based expression. This expression is direct at the first use case. For example pyopencl uses pybind11 this way.

Please see #35027 and #53497 for more details.
