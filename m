From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Clean up / normalize java references and make icedtea the default jre / jdk
Date: Fri, 02 Jan 2015 11:05:19 +0000
Message-ID: <5526.c68519783@nixpkgs.nixlore.dev>
In-Reply-To: <5526@nixpkgs.nixlore.dev>
References: <5526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5526#issuecomment-68519783
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation for using icedtea instead of openjdk?

A random big package is more likely to work with icedtea than with
openjdk (for VUE and Apache Jena I tried using OpenJDK, failed, and had
to switch to IcedTea; are there examples of things broken by IcedTea?).
There are some quirks in openjdk like expecting user-writeable 
/etc/.java directory. It looks like icedtea in general is about taking
openjdk releases and fixing annoying problems...
