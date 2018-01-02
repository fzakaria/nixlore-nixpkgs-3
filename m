From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Tue, 02 Jan 2018 18:18:46 +0000
Message-ID: <33334.c354837672@nixpkgs.nixlore.dev>
In-Reply-To: <33334@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#issuecomment-354837672
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch you've defined a function to build a Python package which has `jellyfish`. However, the function that builds the Python package (`buildPythonPackage`) needs to know that you want `jellyfish` to be a dependency. In this case, what is needed is `propagatedBuildInputs = [ jellyfish ];`.
