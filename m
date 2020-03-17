From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add python hook to enforce PEP420 namespace
Date: Tue, 17 Mar 2020 18:40:37 +0000
Message-ID: <82756.c600234913@nixpkgs.nixlore.dev>
In-Reply-To: <82756@nixpkgs.nixlore.dev>
References: <82756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82756#issuecomment-600234913
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's to help clean up some namespace packages. For example, the google python packages don't build (past the first few root packages) because they are not able to import many google packages (it will import the `__init__.py` from protobuf or google.*, and fail to traverse to other packages), as a result there will be some `ImportError/ModuleError: google.auth could not be imported` and fail a lot of the packages. To have many directories traversed, they need to be PEP420 compliant, or else python will assume that it will be able to import the module from a given `__init__.py`
