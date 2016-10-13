From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package javacpp-presets
Date: Thu, 13 Oct 2016 00:29:37 +0000
Message-ID: <19501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19501
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am developing a Java application with my compiler construction students. We are using LLVM to generate code in a toy compiler implemented in Java. For that we need the library [javacpp-presets](https://github.com/bytedeco/javacpp-presets/). The project is managed using Maven.

Normally maven works great, but this particular library has a platform dependent shared library (built on a CentOS system according to the documentation) which interfaces to LLVM. Because of that the jar downloaded by maven does not work in NixOS.

Ideally I want to continue using maven for our project because we develop in different platforms, including other linux distributions and also Windows.

I am trying to package javacpp-presets in NixOS to overcome this issue. But I do not know how to do that because it is also built by maven, and NixOS does not have support for packaging maven projects, as far as know.

Can someone help with that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19501
