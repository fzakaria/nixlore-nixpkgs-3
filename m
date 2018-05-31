From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: fix compatibility issue with iostat
Date: Thu, 31 May 2018 20:56:11 +0000
Message-ID: <41035.c393677148@nixpkgs.nixlore.dev>
In-Reply-To: <41035@nixpkgs.nixlore.dev>
References: <41035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41035#issuecomment-393677148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41035&attempt_id=dca6ea78-0521-4dd8-88d0-3e1d68d0767b)

Attempted: dd-agent

Partial log (click to expand)
```
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/ddagent.py: interpreter directive changed from "/opt/datadog-agent/embedded/bin/python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/dogstatsd.py: interpreter directive changed from "/opt/datadog-agent/embedded/bin/python" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/packaging/datadog-agent/smartos/dd-agent: interpreter directive changed from "/bin/sh -x" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh -x"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/packaging/datadog-agent/source/agent: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/packaging/datadog-agent/source/install_agent.sh: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/packaging/datadog-agent/source/setup_agent.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/packaging/debian/datadog-agent.init: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/packaging/osx/datadog-agent: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2/agent/utils/pip-allow-failures.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/npi3b6ryic0dr1a8pxfm0ny0hm7hqsms-dd-agent-5.11.2
```
