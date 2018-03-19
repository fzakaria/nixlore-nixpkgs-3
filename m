From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Mon, 19 Mar 2018 02:40:34 +0000
Message-ID: <37314.c374085139@nixpkgs.nixlore.dev>
In-Reply-To: <37314@nixpkgs.nixlore.dev>
References: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314#issuecomment-374085139
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also ran into this. The error message from running in a terminal is:

```
[21862:21862:0318/193843.502490:ERROR:validation_errors.cc(76)] Invalid message: VALIDATION_ERROR_UNEXPECTED_NULL_POINTER (null field 3)
[21862:21862:0318/193843.502513:ERROR:render_process_host_impl.cc(4140)] Terminating render process for bad Mojo message: Received bad user message: Validation failed for ClipboardHost RequestValidator [VALIDATION_ERROR_UNEXPECTED_NULL_POINTER (null field 3)]
[21862:21862:0318/193843.502533:ERROR:bad_message.cc(25)] Terminating renderer for bad IPC message, reason 123
```

Minimal configuration to reproduce: https://gist.github.com/add94e53d01ee7db93a2a2e441760322
