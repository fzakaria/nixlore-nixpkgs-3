From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to figure out lm-sensors
Date: Tue, 27 Sep 2016 05:16:56 +0000
Message-ID: <18991.c249768520@nixpkgs.nixlore.dev>
In-Reply-To: <18991@nixpkgs.nixlore.dev>
References: <18991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18991#issuecomment-249768520
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, with recent hardware the BIOS manages fans, exposing controls through ACPI thermal zones. 

If the fans are running 80-90% capacity, use `sensors` from  `lm_sensors` with the `coretemp` module to see if the processor cores are hot. If they're at room temperature, then you might have a problem with the BIOS configuation
