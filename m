From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bjoern: init at 2.2.2
Date: Tue, 11 Sep 2018 14:17:38 +0000
Message-ID: <45557.c420290484@nixpkgs.nixlore.dev>
In-Reply-To: <45557@nixpkgs.nixlore.dev>
References: <45557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45557#issuecomment-420290484
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asked this of the creator already. The messages that come out are all exceptions.

On 11 September 2018 22:39:35 GMT+10:00, "Robert Schütz" <notifications@github.com> wrote:
>dotlambda commented on this pull request.
>
>
>
>> @@ -0,0 +1,25 @@
>+{ stdenv, buildPythonPackage, fetchPypi, libev, python }:
>+
>+buildPythonPackage rec {
>+  pname = "bjoern";
>+  version = "2.2.2";
>+
>+  src = fetchPypi {
>+    inherit pname version;
>+    sha256 = "1w5z9agacci4shmkg9gh46ifj2a724rrgbykdv14830f7jq3dcmi";
>+  };
>+
>+  buildInputs = [ libev ];
>+
>+  checkPhase = ''
>+    ${python.interpreter} tests/keep-alive-behaviour.py 2>/dev/null
>
>I'm not sure it's wise to use `2>/dev/null`. Having some information
>when something goes wrong would be nice, wouldn't it?
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/45557#pullrequestreview-154181449

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
