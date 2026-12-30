From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvino: 2026.4.0 -> 2026.5.1
Date: Wed, 30 Dec 2026 09:30:47 +0000
Message-ID: <589326.c8216504072@nixpkgs.nixlore.dev>
In-Reply-To: <589326@nixpkgs.nixlore.dev>
References: <589326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589326#issuecomment-8216504072
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review on b6aeab9c83 with the current master and noticed that onnxruntime 1.32.0 still fails in `MatMulNBits.Float32_4b_Accuracy0` with the OpenVINO EP.

In case it's helpful, #604585 includes a backport of openvinotoolkit/openvino#39798 that fixed this in my earlier testing with onnxruntime 1.27.1.

Feel free to pick up anything useful from there!
