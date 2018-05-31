From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: fix compatibility issue with iostat
Date: Thu, 31 May 2018 20:54:51 +0000
Message-ID: <41035.c393676763@nixpkgs.nixlore.dev>
In-Reply-To: <41035@nixpkgs.nixlore.dev>
References: <41035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41035#issuecomment-393676763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41035&attempt_id=ec1dc25a-ab5a-4344-a094-8747fcf61233)

Attempted: dd-agent

Partial log (click to expand)
```
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/packaging/debian/datadog-agent.init: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/packaging/datadog-agent/source/setup_agent.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/packaging/datadog-agent/source/install_agent.sh: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/packaging/datadog-agent/source/agent: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/packaging/datadog-agent/smartos/dd-agent: interpreter directive changed from "/bin/sh -x" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh -x"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/dogstatsd.py: interpreter directive changed from "/opt/datadog-agent/embedded/bin/python" to "/nix/store/1xkxxrd2sd8q78icm687ac8si9miak45-python-2.7.15/bin/python"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/ddagent.py: interpreter directive changed from "/opt/datadog-agent/embedded/bin/python" to "/nix/store/1xkxxrd2sd8q78icm687ac8si9miak45-python-2.7.15/bin/python"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/agent/agent.py: interpreter directive changed from "/opt/datadog-agent/embedded/bin/python" to "/nix/store/1xkxxrd2sd8q78icm687ac8si9miak45-python-2.7.15/bin/python"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2/bin/.dd-jmxfetch-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/6a6l6kpnlhjz8ixwlzv4v8n298gks2my-dd-agent-5.11.2
```
