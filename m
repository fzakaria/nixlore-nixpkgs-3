From: "BEEugene" <BEEugene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 Keras 2.2.4 is not compatible with Tensorflow 1.14 due to multi-gpu
Date: Wed, 13 Nov 2019 10:39:15 +0000
Message-ID: <72799.c553344585@nixpkgs.nixlore.dev>
In-Reply-To: <72799@nixpkgs.nixlore.dev>
References: <72799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72799#issuecomment-553344585
X-GitHub-Login: BEEugene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug may also appear
```
Traceback (most recent call last):
  File "/home/e.baraboshkin/Evgeny/ML/Segmentation/code/train_segm_model.py", line 123, in <module>
    model = Model_gpu().keras_multi_nets_alloc(model)
  File "/home/e.baraboshkin/Evgeny/ML/Segmentation/code/Fresh_seg_models/helpers/device.py", line 49, in keras_multi_nets_alloc
    model = multi_gpu_model(model, gpus=G)
  File "/usr/local/lib/python3.6/dist-packages/keras/utils/multi_gpu_utils.py", line 230, in multi_gpu_model
    outputs = model(inputs)
  File "/usr/local/lib/python3.6/dist-packages/keras/engine/base_layer.py", line 489, in __call__
    output = self.call(inputs, **kwargs)
  File "/usr/local/lib/python3.6/dist-packages/keras/engine/network.py", line 583, in call
    output_tensors, _, _ = self.run_internal_graph(inputs, masks)
  File "/usr/local/lib/python3.6/dist-packages/keras/engine/network.py", line 740, in run_internal_graph
    layer.call(computed_tensor, **kwargs))
  File "/usr/local/lib/python3.6/dist-packages/keras/layers/normalization.py", line 185, in call
    epsilon=self.epsilon)
  File "/usr/local/lib/python3.6/dist-packages/keras/backend/tensorflow_backend.py", line 2309, in normalize_batch_in_training
    if not _has_nchw_support() and list(reduction_axes) == [0, 2, 3]:
  File "/usr/local/lib/python3.6/dist-packages/keras/backend/tensorflow_backend.py", line 521, in _has_nchw_support
    explicitly_on_cpu = _is_current_explicit_device('cpu')
  File "/usr/local/lib/python3.6/dist-packages/keras/backend/tensorflow_backend.py", line 490, in _is_current_explicit_device
    device = _get_current_tf_device()
  File "/usr/local/lib/python3.6/dist-packages/keras/backend/tensorflow_backend.py", line 470, in _get_current_tf_device
    g._apply_device_functions(op)
  File "/usr/local/lib/python3.6/dist-packages/tensorflow_core/python/framework/ops.py", line 4393, in _apply_device_functions
    device_string = device_spec.string_merge(op)
  File "/usr/local/lib/python3.6/dist-packages/tensorflow_core/python/framework/ops.py", line 142, in string_merge
    return self.function.shortcut_string_merge(node_def)
  File "/usr/local/lib/python3.6/dist-packages/tensorflow_core/python/framework/device.py", line 163, in shortcut_string_merge
    result = self.__call__(node_def).to_string()
  File "/usr/local/lib/python3.6/dist-packages/tensorflow_core/python/framework/device.py", line 130, in __call__
    current_device = DeviceSpec.from_string(node_def.device or "")
  File "/usr/local/lib/python3.6/dist-packages/tensorflow_core/python/framework/device_spec.py", line 138, in from_string
    return cls(*cls._string_to_components(spec))
  File "/usr/local/lib/python3.6/dist-packages/tensorflow_core/python/framework/device_spec.py", line 301, in _string_to_components
    splits = [x.split(":") for x in spec.split("/")]
AttributeError: 'DeviceSpecV1' object has no attribute 'split'
```
