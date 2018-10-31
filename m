From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 0.9.3 -> 1.3.0 with vendored UI
Date: Wed, 31 Oct 2018 16:32:52 +0000
Message-ID: <49165.c434756712@nixpkgs.nixlore.dev>
In-Reply-To: <49165@nixpkgs.nixlore.dev>
References: <49165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49165#issuecomment-434756712
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have one small change requests that we can add:

- [ ] Set `Type=notify` on the systemd unit. Apparently this is supported. 
  > When running under systemd on Linux, Consul notifies systemd by sending READY=1 to the $NOTIFY_SOCKET when a LAN join has completed. For this either the join or retry_join option has to be set and the service definition file has to have Type=notify set.
  https://www.consul.io/docs/agent/basics.html#running-an-agent
