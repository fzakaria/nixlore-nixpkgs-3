From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview needs numpy for Python Calculator filter
Date: Mon, 19 Mar 2018 15:48:58 +0000
Message-ID: <37118.c374260735@nixpkgs.nixlore.dev>
In-Reply-To: <37118@nixpkgs.nixlore.dev>
References: <37118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37118#issuecomment-374260735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might have luck adding `-DPYTHON_EXECUTABLE=${pythonWithNumpy.interpreter}` to `cmakeFlags`. See https://gitlab.kitware.com/paraview/paraview/blob/master/CMakeLists.txt#L563.
Btw, I think it's better to name it just `python` instead of `pythonWithNumpy`.
