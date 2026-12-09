From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 09 Dec 2026 10:06:59 +0000
Message-ID: <598757.c7547485873@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7547485873
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209100659.3ohjnFlsjBtHuy4wBy8u1iG253MiP9nyzVz8u9kaUNs@z>

For future reference:

```
composable_kernel-test--device_grouped_conv2d_bwd_data_nhwgc_instance   1.8ks/30min
composable_kernel-test--device_grouped_conv2d_fwd_bias_bnorm_clamp_nhwgc_instance       1.3ks/22min
composable_kernel-test--device_grouped_conv3d_fwd_bias_bnorm_clamp_ndhwgc_instance      1.3ks/22min
composable_kernel-test--device_grouped_conv3d_bwd_weight_ndhwgc_instance        1.2ks
20 minutes
composable_kernel-test--device_grouped_conv2d_bwd_weight_nhwgc_instance 1.1ks
composable_kernel-test--device_grouped_conv2d_fwd_nhwgc_instance        1.1ks
composable_kernel-test--device_grouped_conv3d_fwd_ndhwgc_instance       950.0s
composable_kernel-test--device_grouped_conv3d_fwd_bias_clamp_ndhwgc_instance    937.0s
composable_kernel-test--device_grouped_conv2d_fwd_bias_clamp_nhwgc_instance     766.0s
composable_kernel-test--device_grouped_conv3d_bwd_data_ndhwgc_instance  705.0s
composable_kernel-test--device_grouped_conv2d_fwd_clamp_nhwgc_instance  655.0s
composable_kernel-test--device_grouped_conv3d_fwd_clamp_ndhwgc_instance 648.0s
composable_kernel-test--device_grouped_convnd_bwd_weight_instance       617.0s/11minues
10 minutes
composable_kernel-test--device_grouped_conv3d_bwd_weight_bilinear_ndhwgc_instance       573.0s
composable_kernel-test--device_grouped_conv3d_bwd_data_bilinear_ndhwgc_instance 553.0s
composable_kernel-test--device_grouped_conv3d_bwd_data_scale_ndhwgc_instance    481.0s
composable_kernel-test--device_grouped_conv3d_fwd_convscale_ndhwgc_instance     445.0s
composable_kernel-test--device_grouped_conv3d_bwd_weight_scale_ndhwgc_instance  444.0s
composable_kernel-test--device_quantization_instance    367.0s
composable_kernel-test--device_grouped_conv3d_fwd_convscale_add_ndhwgc_instance 353.0s
composable_kernel-test--device_grouped_conv3d_fwd_convscale_relu_ndhwgc_instance        352.0s
composable_kernel-test--device_grouped_conv3d_fwd_convinvscale_ndhwgc_instance  348.0s
3 minutes
composable_kernel-test--device_grouped_conv3d_fwd_bilinear_ndhwgc_instance      222.0s
composable_kernel-test--device_grouped_conv3d_fwd_scale_ndhwgc_instance 208.0s
composable_kernel-test--device_grouped_conv3d_fwd_scaleadd_ab_ndhwgc_instance   186.0s
composable_kernel-test--device_grouped_conv3d_fwd_scaleadd_scaleadd_relu_ndhwgc_instance        118.0s
composable_kernel-test--device_grouped_conv3d_fwd_dynamic_op_ndhwgc_instance    104.0s
composable_kernel-test--device_grouped_conv2d_fwd_dynamic_op_nhwgc_instance     100.0s
composable_kernel-test--device_conv2d_bwd_data_instance 53.0s
composable_kernel-test--device_conv3d_bwd_data_instance 39.0s
composable_kernel-test--device_conv1d_bwd_data_instance 30.0s
composable_kernel-test--device_conv2d_fwd_instance      19.0s
composable_kernel-test--device_conv2d_fwd_bias_relu_instance    19.0s
composable_kernel-test--device_conv2d_fwd_bias_relu_add_instance        19.0s
```
There are really only a few long make targets. The grouping could be slightly improved in a followup PR.
