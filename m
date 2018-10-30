From: "hartcw" <hartcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antimony fails to build
Date: Tue, 30 Oct 2018 10:28:15 +0000
Message-ID: <42811.c434247773@nixpkgs.nixlore.dev>
In-Reply-To: <42811@nixpkgs.nixlore.dev>
References: <42811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42811#issuecomment-434247773
X-GitHub-Login: hartcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this same compile error with python, but on a different project.
The reason there was that the project used Qt, and Qt headers #define "slots" to something else.

This fixed it for me:

    #ifdef slots
    #undef slots
    #endif

    #include <Python.h>
