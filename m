From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Mon, 15 Sep 2014 12:05:09 +0000
Message-ID: <3986.c55581264@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-55581264
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens See my latest comment. Also, the image build function currently needs to have a ssh-pub-key in the NIX_PATH, which hardcodes the SSH public key for root.

The metadata 'cdrom' is mounted at /metadata. Next step should be to parse the info there and process SSH public key that is passed to the instance, and make it appear in /root/.ssh/authorized_keys. This would eliminate the need to hardcode the SSH public key in the image.

Then we need to figure out why the machine does not get into 'running' state, which seems to prevent the Azure firewall from applying the firewall rules. They seem to be passing some API endpoint address via 'option 245' in DHCP (https://github.com/Azure/WALinuxAgent/blob/2.0/waagent#L4094), which is then used to pass some status information to the API. This is done in the agent somewhere I think.
