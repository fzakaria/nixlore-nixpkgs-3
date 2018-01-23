From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 23 Jan 2018 16:48:48 +0000
Message-ID: <34188.c359854315@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-359854315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Providing `pip` conditionally won't work because home-assistant will still check whether it is running inside a virtualenv. I've previously tried removing https://github.com/home-assistant/home-assistant/blob/master/homeassistant/util/package.py#L10 but some home-assistant component seems to import `running_under_virtualenv`.
