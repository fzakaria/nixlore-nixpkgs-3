From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Tue, 10 Jul 2018 18:33:59 +0000
Message-ID: <42735.c403923236@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-403923236
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this small patch makes bazel fail before it starts the build in case there’s still dependencies missing.

`tools/cpp/cc_configure` and a few others reference a project called `@bazel_tools`, which doesn’t seem to be mentioned in the `WORKSPACE` file, so perhaps this is an oversight of upstream.
Will try to fix this tomorrow.
