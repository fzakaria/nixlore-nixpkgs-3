From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-cors: fix build
Date: Fri, 01 Nov 2019 21:28:34 +0000
Message-ID: <72479.c548957123@nixpkgs.nixlore.dev>
In-Reply-To: <72479@nixpkgs.nixlore.dev>
References: <72479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72479#issuecomment-548957123
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>although this allows for the tests to pass, is it invalidating the point of the tests? 

Totally agree, but in this case the [test](https://github.com/corydolphin/flask-cors/blob/master/tests/decorator/test_exception_interception.py#L86) was broken because a [Flask error handler change](https://github.com/pallets/flask/pull/3266), and it would cause to send the `Access-Control-Allow-Origin`header on a internal flask error; it's a bug, but not a breaking bug.
