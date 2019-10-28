From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of aarch64 builders is blocking nixos-unstable channel
Date: Mon, 28 Oct 2019 19:11:37 +0000
Message-ID: <72159.c547102172@nixpkgs.nixlore.dev>
In-Reply-To: <72159@nixpkgs.nixlore.dev>
References: <72159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72159#issuecomment-547102172
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, Packet started provisioning and deprovisioning our c2.large.arm's in a tight loop:

![image](https://user-images.githubusercontent.com/76716/67709285-f10ff200-f9bd-11e9-9fef-834c1ee4fdb0.png)

![image](https://user-images.githubusercontent.com/76716/67709302-f8cf9680-f9bd-11e9-9a26-453d68dbaa6d.png)

This left us with an average of one machine at a time, but that one machine wasn't up long enough for it to actually do any useful work:

![image](https://user-images.githubusercontent.com/76716/67709357-13097480-f9be-11e9-97e2-a3ebd45a762d.png)


(data: https://status.nixos.org/grafana/d/27bz8SAWk/packet-provisioning-churn?orgId=1&from=1572123600000&to=1572192154115)


Once this problem resolved we were back up to a more normal capacity of ~4 spot instances. This brought our capacity up a good bit:

![image](https://user-images.githubusercontent.com/76716/67709482-5532b600-f9be-11e9-9004-3a94b7c93407.png)


At the same time, I realized the permanent ARM hardware had fallen off the map too, due to a failed boot a few days ago. This compounded with new rebuilds of the ARM hardware images failing due to a [bug in the tests for the JSON library for Nix](https://github.com/nlohmann/json/issues/1816). Because of these failing builds, no reboots were attempted. A reboot would have solved these problems.

I [switched the builders](https://github.com/grahamc/packet-nix-builder/commit/299e36e6012625c07d11008512169aa59c910ba3) from the 19.09-small channel to 19.09, as it has more tests for aarch64 and a working Nix build.

This update is currently working its way through the deploy process, having successfully built the images for the ARM machines: https://buildkite.com/grahamc/packet-nix-builder/builds/145

Already, capacity is up even more than after the spot market stabilized: 

![image](https://user-images.githubusercontent.com/76716/67709811-fc175200-f9be-11e9-98bd-10a5d9575812.png)

and once those remaining builders are rebooted, the capacity will rise further. (data: https://status.nixos.org/grafana/d/MJw9PcAiz/hydra-jobs?orgId=1&from=now-2d&to=now&fullscreen&panelId=15&refresh=30s)

Additionally, I canceled all queued non-current jobs in Hydra to reduce the queue and focus on getting the channel out.

I'm expecting and hoping this issue is solved, and that the remaining build tasks will be processed promptly.
